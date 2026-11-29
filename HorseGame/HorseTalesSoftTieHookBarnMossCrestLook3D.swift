import SceneKit
import UIKit

/// Soft HT SoftTieHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILIBlooms(on: root)
        addILIStems(on: root)
        addILILeaves(on: root)
        addILIBees(on: root)
        addILIDew(on: root)
        addILIGrass(on: root)
        addILIButterfly(on: root)
        addILIStone(on: root)
        addILISoil(on: root)
        addILICloth(on: root)
        addILIBase(on: root)
        addILIShadow(on: root)
        polishSoftTieHookBarnMossCrestMaterials(on: root)
    }

    private static func addILIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILIStems(on root: SCNNode) {
        if root.childNode(withName: "htILIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILILeaves(on root: SCNNode) {
        if root.childNode(withName: "htILILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILIBees(on root: SCNNode) {
        if root.childNode(withName: "htILIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILIDew(on root: SCNNode) {
        if root.childNode(withName: "htILIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILIGrass(on root: SCNNode) {
        if root.childNode(withName: "htILIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILIStone(on root: SCNNode) {
        if root.childNode(withName: "htILIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILISoil(on root: SCNNode) {
        if root.childNode(withName: "htILISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILICloth(on root: SCNNode) {
        if root.childNode(withName: "htILICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILIBase(on root: SCNNode) {
        if root.childNode(withName: "htILIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILIShadow(on root: SCNNode) {
        if root.childNode(withName: "htILIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
