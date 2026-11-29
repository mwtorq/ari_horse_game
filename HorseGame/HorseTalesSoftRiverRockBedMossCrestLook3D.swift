import SceneKit
import UIKit

/// Soft HT SoftRiverRockBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiverRockBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOJBlooms(on: root)
        addDOJStems(on: root)
        addDOJLeaves(on: root)
        addDOJBees(on: root)
        addDOJDew(on: root)
        addDOJGrass(on: root)
        addDOJButterfly(on: root)
        addDOJStone(on: root)
        addDOJSoil(on: root)
        addDOJCloth(on: root)
        addDOJBase(on: root)
        addDOJShadow(on: root)
        polishSoftRiverRockBedMossCrestMaterials(on: root)
    }

    private static func addDOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiverRockBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOJStems(on root: SCNNode) {
        if root.childNode(withName: "htDOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiverRockBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiverRockBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOJBees(on root: SCNNode) {
        if root.childNode(withName: "htDOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiverRockBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOJDew(on root: SCNNode) {
        if root.childNode(withName: "htDOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiverRockBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiverRockBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiverRockBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOJStone(on root: SCNNode) {
        if root.childNode(withName: "htDOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiverRockBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiverRockBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiverRockBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOJBase(on root: SCNNode) {
        if root.childNode(withName: "htDOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiverRockBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiverRockBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiverRockBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
