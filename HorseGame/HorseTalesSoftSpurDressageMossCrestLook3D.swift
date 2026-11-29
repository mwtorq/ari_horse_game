import SceneKit
import UIKit

/// Soft HT SoftSpurDressageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurDressageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBJBlooms(on: root)
        addIBJStems(on: root)
        addIBJLeaves(on: root)
        addIBJBees(on: root)
        addIBJDew(on: root)
        addIBJGrass(on: root)
        addIBJButterfly(on: root)
        addIBJStone(on: root)
        addIBJSoil(on: root)
        addIBJCloth(on: root)
        addIBJBase(on: root)
        addIBJShadow(on: root)
        polishSoftSpurDressageMossCrestMaterials(on: root)
    }

    private static func addIBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurDressageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBJStems(on root: SCNNode) {
        if root.childNode(withName: "htIBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurDressageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurDressageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBJBees(on root: SCNNode) {
        if root.childNode(withName: "htIBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurDressageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBJDew(on root: SCNNode) {
        if root.childNode(withName: "htIBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurDressageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurDressageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurDressageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBJStone(on root: SCNNode) {
        if root.childNode(withName: "htIBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurDressageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurDressageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurDressageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBJBase(on root: SCNNode) {
        if root.childNode(withName: "htIBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurDressageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurDressageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurDressageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
