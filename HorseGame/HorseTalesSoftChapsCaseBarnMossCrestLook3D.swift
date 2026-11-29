import SceneKit
import UIKit

/// Soft HT SoftChapsCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHJBlooms(on: root)
        addIHJStems(on: root)
        addIHJLeaves(on: root)
        addIHJBees(on: root)
        addIHJDew(on: root)
        addIHJGrass(on: root)
        addIHJButterfly(on: root)
        addIHJStone(on: root)
        addIHJSoil(on: root)
        addIHJCloth(on: root)
        addIHJBase(on: root)
        addIHJShadow(on: root)
        polishSoftChapsCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHJStems(on root: SCNNode) {
        if root.childNode(withName: "htIHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHJBees(on root: SCNNode) {
        if root.childNode(withName: "htIHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHJDew(on root: SCNNode) {
        if root.childNode(withName: "htIHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHJStone(on root: SCNNode) {
        if root.childNode(withName: "htIHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHJBase(on root: SCNNode) {
        if root.childNode(withName: "htIHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
