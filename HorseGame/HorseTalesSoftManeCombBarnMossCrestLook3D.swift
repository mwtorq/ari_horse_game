import SceneKit
import UIKit

/// Soft HT SoftManeCombBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeCombBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFWBlooms(on: root)
        addFFWStems(on: root)
        addFFWLeaves(on: root)
        addFFWBees(on: root)
        addFFWDew(on: root)
        addFFWGrass(on: root)
        addFFWButterfly(on: root)
        addFFWStone(on: root)
        addFFWSoil(on: root)
        addFFWCloth(on: root)
        addFFWBase(on: root)
        addFFWShadow(on: root)
        polishSoftManeCombBarnMossCrestMaterials(on: root)
    }

    private static func addFFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeCombBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFWStems(on root: SCNNode) {
        if root.childNode(withName: "htFFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeCombBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeCombBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFWBees(on root: SCNNode) {
        if root.childNode(withName: "htFFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeCombBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFWDew(on root: SCNNode) {
        if root.childNode(withName: "htFFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeCombBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeCombBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeCombBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFWStone(on root: SCNNode) {
        if root.childNode(withName: "htFFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeCombBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManeCombBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManeCombBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFWBase(on root: SCNNode) {
        if root.childNode(withName: "htFFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManeCombBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManeCombBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeCombBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
