import SceneKit
import UIKit

/// Soft HT SoftStrawBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPOBlooms(on: root)
        addFPOStems(on: root)
        addFPOLeaves(on: root)
        addFPOBees(on: root)
        addFPODew(on: root)
        addFPOGrass(on: root)
        addFPOButterfly(on: root)
        addFPOStone(on: root)
        addFPOSoil(on: root)
        addFPOCloth(on: root)
        addFPOBase(on: root)
        addFPOShadow(on: root)
        polishSoftStrawBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPOStems(on root: SCNNode) {
        if root.childNode(withName: "htFPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPOBees(on root: SCNNode) {
        if root.childNode(withName: "htFPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPODew(on root: SCNNode) {
        if root.childNode(withName: "htFPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPOStone(on root: SCNNode) {
        if root.childNode(withName: "htFPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPOBase(on root: SCNNode) {
        if root.childNode(withName: "htFPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
