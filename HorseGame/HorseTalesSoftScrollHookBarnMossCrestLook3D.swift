import SceneKit
import UIKit

/// Soft HT SoftScrollHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJISBlooms(on: root)
        addJISStems(on: root)
        addJISLeaves(on: root)
        addJISBees(on: root)
        addJISDew(on: root)
        addJISGrass(on: root)
        addJISButterfly(on: root)
        addJISStone(on: root)
        addJISSoil(on: root)
        addJISCloth(on: root)
        addJISBase(on: root)
        addJISShadow(on: root)
        polishSoftScrollHookBarnMossCrestMaterials(on: root)
    }

    private static func addJISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJISStems(on root: SCNNode) {
        if root.childNode(withName: "htJISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJISBees(on root: SCNNode) {
        if root.childNode(withName: "htJISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJISDew(on root: SCNNode) {
        if root.childNode(withName: "htJISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJISGrass(on root: SCNNode) {
        if root.childNode(withName: "htJISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJISStone(on root: SCNNode) {
        if root.childNode(withName: "htJISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJISSoil(on root: SCNNode) {
        if root.childNode(withName: "htJISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJISCloth(on root: SCNNode) {
        if root.childNode(withName: "htJISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJISBase(on root: SCNNode) {
        if root.childNode(withName: "htJISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJISShadow(on root: SCNNode) {
        if root.childNode(withName: "htJISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJISShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
