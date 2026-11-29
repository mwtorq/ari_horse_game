import SceneKit
import UIKit

/// Soft HT SoftSpringHarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringHarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAABlooms(on: root)
        addCAAStems(on: root)
        addCAALeaves(on: root)
        addCAABees(on: root)
        addCAADew(on: root)
        addCAAGrass(on: root)
        addCAAButterfly(on: root)
        addCAAStone(on: root)
        addCAASoil(on: root)
        addCAACloth(on: root)
        addCAABase(on: root)
        addCAAShadow(on: root)
        polishSoftSpringHarrowMossCrestMaterials(on: root)
    }

    private static func addCAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringHarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAAStems(on root: SCNNode) {
        if root.childNode(withName: "htCAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringHarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringHarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAABees(on root: SCNNode) {
        if root.childNode(withName: "htCAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringHarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAADew(on root: SCNNode) {
        if root.childNode(withName: "htCAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringHarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringHarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringHarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAAStone(on root: SCNNode) {
        if root.childNode(withName: "htCAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringHarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAASoil(on root: SCNNode) {
        if root.childNode(withName: "htCAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAACloth(on root: SCNNode) {
        if root.childNode(withName: "htCAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAABase(on root: SCNNode) {
        if root.childNode(withName: "htCAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringHarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
