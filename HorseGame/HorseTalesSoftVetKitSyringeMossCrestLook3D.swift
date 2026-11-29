import SceneKit
import UIKit

/// Soft HT SoftVetKitSyringeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitSyringeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLJBlooms(on: root)
        addHLJStems(on: root)
        addHLJLeaves(on: root)
        addHLJBees(on: root)
        addHLJDew(on: root)
        addHLJGrass(on: root)
        addHLJButterfly(on: root)
        addHLJStone(on: root)
        addHLJSoil(on: root)
        addHLJCloth(on: root)
        addHLJBase(on: root)
        addHLJShadow(on: root)
        polishSoftVetKitSyringeMossCrestMaterials(on: root)
    }

    private static func addHLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitSyringeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLJStems(on root: SCNNode) {
        if root.childNode(withName: "htHLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitSyringeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitSyringeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLJBees(on root: SCNNode) {
        if root.childNode(withName: "htHLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitSyringeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLJDew(on root: SCNNode) {
        if root.childNode(withName: "htHLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitSyringeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitSyringeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitSyringeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLJStone(on root: SCNNode) {
        if root.childNode(withName: "htHLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitSyringeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitSyringeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitSyringeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLJBase(on root: SCNNode) {
        if root.childNode(withName: "htHLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitSyringeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitSyringeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitSyringeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
