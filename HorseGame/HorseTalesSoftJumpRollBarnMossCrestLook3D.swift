import SceneKit
import UIKit

/// Soft HT SoftJumpRollBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpRollBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHESBlooms(on: root)
        addHESStems(on: root)
        addHESLeaves(on: root)
        addHESBees(on: root)
        addHESDew(on: root)
        addHESGrass(on: root)
        addHESButterfly(on: root)
        addHESStone(on: root)
        addHESSoil(on: root)
        addHESCloth(on: root)
        addHESBase(on: root)
        addHESShadow(on: root)
        polishSoftJumpRollBarnMossCrestMaterials(on: root)
    }

    private static func addHESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpRollBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHESStems(on root: SCNNode) {
        if root.childNode(withName: "htHESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpRollBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpRollBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHESBees(on root: SCNNode) {
        if root.childNode(withName: "htHESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpRollBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHESDew(on root: SCNNode) {
        if root.childNode(withName: "htHESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpRollBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHESGrass(on root: SCNNode) {
        if root.childNode(withName: "htHESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpRollBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpRollBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHESStone(on root: SCNNode) {
        if root.childNode(withName: "htHESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpRollBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHESSoil(on root: SCNNode) {
        if root.childNode(withName: "htHESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpRollBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHESCloth(on root: SCNNode) {
        if root.childNode(withName: "htHESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpRollBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHESBase(on root: SCNNode) {
        if root.childNode(withName: "htHESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpRollBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHESShadow(on root: SCNNode) {
        if root.childNode(withName: "htHESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHESShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpRollBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpRollBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
