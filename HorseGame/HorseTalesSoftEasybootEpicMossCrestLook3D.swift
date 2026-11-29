import SceneKit
import UIKit

/// Soft HT SoftEasybootEpicMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasybootEpicMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHMBlooms(on: root)
        addCHMStems(on: root)
        addCHMLeaves(on: root)
        addCHMBees(on: root)
        addCHMDew(on: root)
        addCHMGrass(on: root)
        addCHMButterfly(on: root)
        addCHMStone(on: root)
        addCHMSoil(on: root)
        addCHMCloth(on: root)
        addCHMBase(on: root)
        addCHMShadow(on: root)
        polishSoftEasybootEpicMossCrestMaterials(on: root)
    }

    private static func addCHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasybootEpicMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHMStems(on root: SCNNode) {
        if root.childNode(withName: "htCHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasybootEpicMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasybootEpicMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHMBees(on root: SCNNode) {
        if root.childNode(withName: "htCHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasybootEpicMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHMDew(on root: SCNNode) {
        if root.childNode(withName: "htCHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasybootEpicMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasybootEpicMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasybootEpicMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHMStone(on root: SCNNode) {
        if root.childNode(withName: "htCHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasybootEpicMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasybootEpicMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasybootEpicMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHMBase(on root: SCNNode) {
        if root.childNode(withName: "htCHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasybootEpicMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasybootEpicMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasybootEpicMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
