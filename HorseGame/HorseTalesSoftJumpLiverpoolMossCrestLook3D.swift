import SceneKit
import UIKit

/// Soft HT SoftJumpLiverpoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpLiverpoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEIBlooms(on: root)
        addHEIStems(on: root)
        addHEILeaves(on: root)
        addHEIBees(on: root)
        addHEIDew(on: root)
        addHEIGrass(on: root)
        addHEIButterfly(on: root)
        addHEIStone(on: root)
        addHEISoil(on: root)
        addHEICloth(on: root)
        addHEIBase(on: root)
        addHEIShadow(on: root)
        polishSoftJumpLiverpoolMossCrestMaterials(on: root)
    }

    private static func addHEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpLiverpoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEIStems(on root: SCNNode) {
        if root.childNode(withName: "htHEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpLiverpoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpLiverpoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEIBees(on root: SCNNode) {
        if root.childNode(withName: "htHEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpLiverpoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEIDew(on root: SCNNode) {
        if root.childNode(withName: "htHEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpLiverpoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpLiverpoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpLiverpoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEIStone(on root: SCNNode) {
        if root.childNode(withName: "htHEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpLiverpoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEISoil(on root: SCNNode) {
        if root.childNode(withName: "htHEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpLiverpoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEICloth(on root: SCNNode) {
        if root.childNode(withName: "htHEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpLiverpoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEIBase(on root: SCNNode) {
        if root.childNode(withName: "htHEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpLiverpoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpLiverpoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpLiverpoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
