import SceneKit
import UIKit

/// Soft HT SoftTubeHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRIBlooms(on: root)
        addJRIStems(on: root)
        addJRILeaves(on: root)
        addJRIBees(on: root)
        addJRIDew(on: root)
        addJRIGrass(on: root)
        addJRIButterfly(on: root)
        addJRIStone(on: root)
        addJRISoil(on: root)
        addJRICloth(on: root)
        addJRIBase(on: root)
        addJRIShadow(on: root)
        polishSoftTubeHookBarnMossCrestMaterials(on: root)
    }

    private static func addJRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRIStems(on root: SCNNode) {
        if root.childNode(withName: "htJRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRIBees(on root: SCNNode) {
        if root.childNode(withName: "htJRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRIDew(on root: SCNNode) {
        if root.childNode(withName: "htJRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRIStone(on root: SCNNode) {
        if root.childNode(withName: "htJRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRISoil(on root: SCNNode) {
        if root.childNode(withName: "htJRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRICloth(on root: SCNNode) {
        if root.childNode(withName: "htJRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRIBase(on root: SCNNode) {
        if root.childNode(withName: "htJRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
