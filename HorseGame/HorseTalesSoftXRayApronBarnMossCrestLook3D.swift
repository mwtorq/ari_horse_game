import SceneKit
import UIKit

/// Soft HT SoftXRayApronBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayApronBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGPBlooms(on: root)
        addGGPStems(on: root)
        addGGPLeaves(on: root)
        addGGPBees(on: root)
        addGGPDew(on: root)
        addGGPGrass(on: root)
        addGGPButterfly(on: root)
        addGGPStone(on: root)
        addGGPSoil(on: root)
        addGGPCloth(on: root)
        addGGPBase(on: root)
        addGGPShadow(on: root)
        polishSoftXRayApronBarnMossCrestMaterials(on: root)
    }

    private static func addGGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayApronBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGPStems(on root: SCNNode) {
        if root.childNode(withName: "htGGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayApronBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayApronBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGPBees(on root: SCNNode) {
        if root.childNode(withName: "htGGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayApronBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGPDew(on root: SCNNode) {
        if root.childNode(withName: "htGGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayApronBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayApronBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayApronBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGPStone(on root: SCNNode) {
        if root.childNode(withName: "htGGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayApronBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXRayApronBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXRayApronBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGPBase(on root: SCNNode) {
        if root.childNode(withName: "htGGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXRayApronBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXRayApronBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayApronBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
