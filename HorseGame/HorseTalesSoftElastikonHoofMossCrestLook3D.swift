import SceneKit
import UIKit

/// Soft HT SoftElastikonHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElastikonHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBJBlooms(on: root)
        addFBJStems(on: root)
        addFBJLeaves(on: root)
        addFBJBees(on: root)
        addFBJDew(on: root)
        addFBJGrass(on: root)
        addFBJButterfly(on: root)
        addFBJStone(on: root)
        addFBJSoil(on: root)
        addFBJCloth(on: root)
        addFBJBase(on: root)
        addFBJShadow(on: root)
        polishSoftElastikonHoofMossCrestMaterials(on: root)
    }

    private static func addFBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softElastikonHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBJStems(on root: SCNNode) {
        if root.childNode(withName: "htFBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softElastikonHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softElastikonHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBJBees(on root: SCNNode) {
        if root.childNode(withName: "htFBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softElastikonHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBJDew(on root: SCNNode) {
        if root.childNode(withName: "htFBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softElastikonHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softElastikonHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softElastikonHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBJStone(on root: SCNNode) {
        if root.childNode(withName: "htFBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softElastikonHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElastikonHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElastikonHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBJBase(on root: SCNNode) {
        if root.childNode(withName: "htFBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElastikonHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElastikonHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElastikonHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
