import SceneKit
import UIKit

/// Soft HT SoftChapsOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGPBlooms(on: root)
        addIGPStems(on: root)
        addIGPLeaves(on: root)
        addIGPBees(on: root)
        addIGPDew(on: root)
        addIGPGrass(on: root)
        addIGPButterfly(on: root)
        addIGPStone(on: root)
        addIGPSoil(on: root)
        addIGPCloth(on: root)
        addIGPBase(on: root)
        addIGPShadow(on: root)
        polishSoftChapsOilBarnMossCrestMaterials(on: root)
    }

    private static func addIGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGPStems(on root: SCNNode) {
        if root.childNode(withName: "htIGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGPBees(on root: SCNNode) {
        if root.childNode(withName: "htIGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGPDew(on root: SCNNode) {
        if root.childNode(withName: "htIGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGPStone(on root: SCNNode) {
        if root.childNode(withName: "htIGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGPBase(on root: SCNNode) {
        if root.childNode(withName: "htIGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
