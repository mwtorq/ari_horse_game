import SceneKit
import UIKit

/// Soft HT SoftPaddockWalkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockWalkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIOBlooms(on: root)
        addGIOStems(on: root)
        addGIOLeaves(on: root)
        addGIOBees(on: root)
        addGIODew(on: root)
        addGIOGrass(on: root)
        addGIOButterfly(on: root)
        addGIOStone(on: root)
        addGIOSoil(on: root)
        addGIOCloth(on: root)
        addGIOBase(on: root)
        addGIOShadow(on: root)
        polishSoftPaddockWalkerMossCrestMaterials(on: root)
    }

    private static func addGIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockWalkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIOStems(on root: SCNNode) {
        if root.childNode(withName: "htGIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockWalkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockWalkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIOBees(on root: SCNNode) {
        if root.childNode(withName: "htGIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockWalkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIODew(on root: SCNNode) {
        if root.childNode(withName: "htGIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockWalkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockWalkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockWalkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIOStone(on root: SCNNode) {
        if root.childNode(withName: "htGIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockWalkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockWalkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockWalkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIOBase(on root: SCNNode) {
        if root.childNode(withName: "htGIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockWalkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockWalkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockWalkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
