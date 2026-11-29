import SceneKit
import UIKit

/// Soft HT SoftCreaseNailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreaseNailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCWBlooms(on: root)
        addCCWStems(on: root)
        addCCWLeaves(on: root)
        addCCWBees(on: root)
        addCCWDew(on: root)
        addCCWGrass(on: root)
        addCCWButterfly(on: root)
        addCCWStone(on: root)
        addCCWSoil(on: root)
        addCCWCloth(on: root)
        addCCWBase(on: root)
        addCCWShadow(on: root)
        polishSoftCreaseNailMossCrestMaterials(on: root)
    }

    private static func addCCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreaseNailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCWStems(on root: SCNNode) {
        if root.childNode(withName: "htCCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreaseNailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreaseNailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCWBees(on root: SCNNode) {
        if root.childNode(withName: "htCCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreaseNailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCWDew(on root: SCNNode) {
        if root.childNode(withName: "htCCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreaseNailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreaseNailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreaseNailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCWStone(on root: SCNNode) {
        if root.childNode(withName: "htCCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreaseNailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreaseNailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreaseNailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCWBase(on root: SCNNode) {
        if root.childNode(withName: "htCCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreaseNailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreaseNailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreaseNailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
