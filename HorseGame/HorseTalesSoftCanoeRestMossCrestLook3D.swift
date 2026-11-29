import SceneKit
import UIKit

/// Soft HT SoftCanoeRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanoeRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImxBlooms(on: root)
        addImxStems(on: root)
        addImxLeaves(on: root)
        addImxBees(on: root)
        addImxDew(on: root)
        addImxGrass(on: root)
        addImxButterfly(on: root)
        addImxStone(on: root)
        addImxSoil(on: root)
        addImxCloth(on: root)
        addImxBase(on: root)
        addImxShadow(on: root)
        polishSoftCanoeRestMossCrestMaterials(on: root)
    }

    private static func addImxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanoeRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImxStems(on root: SCNNode) {
        if root.childNode(withName: "htImxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanoeRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanoeRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImxBees(on root: SCNNode) {
        if root.childNode(withName: "htImxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanoeRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImxDew(on root: SCNNode) {
        if root.childNode(withName: "htImxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanoeRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImxGrass(on root: SCNNode) {
        if root.childNode(withName: "htImxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanoeRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanoeRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImxStone(on root: SCNNode) {
        if root.childNode(withName: "htImxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanoeRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImxSoil(on root: SCNNode) {
        if root.childNode(withName: "htImxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoeRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImxCloth(on root: SCNNode) {
        if root.childNode(withName: "htImxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoeRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImxBase(on root: SCNNode) {
        if root.childNode(withName: "htImxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoeRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImxShadow(on root: SCNNode) {
        if root.childNode(withName: "htImxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoeRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanoeRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
