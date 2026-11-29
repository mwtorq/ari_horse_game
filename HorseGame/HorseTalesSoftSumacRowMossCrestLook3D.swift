import SceneKit
import UIKit

/// Soft HT SoftSumacRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSumacRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGZBlooms(on: root)
        addAGZStems(on: root)
        addAGZLeaves(on: root)
        addAGZBees(on: root)
        addAGZDew(on: root)
        addAGZGrass(on: root)
        addAGZButterfly(on: root)
        addAGZStone(on: root)
        addAGZSoil(on: root)
        addAGZCloth(on: root)
        addAGZBase(on: root)
        addAGZShadow(on: root)
        polishSoftSumacRowMossCrestMaterials(on: root)
    }

    private static func addAGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSumacRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGZStems(on root: SCNNode) {
        if root.childNode(withName: "htAGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSumacRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSumacRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGZBees(on root: SCNNode) {
        if root.childNode(withName: "htAGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSumacRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGZDew(on root: SCNNode) {
        if root.childNode(withName: "htAGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSumacRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSumacRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSumacRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGZStone(on root: SCNNode) {
        if root.childNode(withName: "htAGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSumacRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGZBase(on root: SCNNode) {
        if root.childNode(withName: "htAGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSumacRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
