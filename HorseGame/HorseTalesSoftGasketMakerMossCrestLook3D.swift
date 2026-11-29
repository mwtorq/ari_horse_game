import SceneKit
import UIKit

/// Soft HT SoftGasketMakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGasketMakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDOBlooms(on: root)
        addEDOStems(on: root)
        addEDOLeaves(on: root)
        addEDOBees(on: root)
        addEDODew(on: root)
        addEDOGrass(on: root)
        addEDOButterfly(on: root)
        addEDOStone(on: root)
        addEDOSoil(on: root)
        addEDOCloth(on: root)
        addEDOBase(on: root)
        addEDOShadow(on: root)
        polishSoftGasketMakerMossCrestMaterials(on: root)
    }

    private static func addEDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGasketMakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDOStems(on root: SCNNode) {
        if root.childNode(withName: "htEDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGasketMakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGasketMakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDOBees(on root: SCNNode) {
        if root.childNode(withName: "htEDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGasketMakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDODew(on root: SCNNode) {
        if root.childNode(withName: "htEDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGasketMakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGasketMakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGasketMakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDOStone(on root: SCNNode) {
        if root.childNode(withName: "htEDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGasketMakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGasketMakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGasketMakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDOBase(on root: SCNNode) {
        if root.childNode(withName: "htEDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGasketMakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGasketMakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGasketMakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
