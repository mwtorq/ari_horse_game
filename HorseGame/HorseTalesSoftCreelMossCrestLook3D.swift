import SceneKit
import UIKit

/// Soft HT SoftCreelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMmxBlooms(on: root)
        addMmxStems(on: root)
        addMmxLeaves(on: root)
        addMmxBees(on: root)
        addMmxDew(on: root)
        addMmxGrass(on: root)
        addMmxButterfly(on: root)
        addMmxStone(on: root)
        addMmxSoil(on: root)
        addMmxCloth(on: root)
        addMmxBase(on: root)
        addMmxShadow(on: root)
        polishSoftCreelMossCrestMaterials(on: root)
    }

    private static func addMmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmxStems(on root: SCNNode) {
        if root.childNode(withName: "htMmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmxBees(on root: SCNNode) {
        if root.childNode(withName: "htMmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmxDew(on root: SCNNode) {
        if root.childNode(withName: "htMmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmxStone(on root: SCNNode) {
        if root.childNode(withName: "htMmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmxBase(on root: SCNNode) {
        if root.childNode(withName: "htMmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
