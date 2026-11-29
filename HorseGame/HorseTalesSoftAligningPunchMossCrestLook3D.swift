import SceneKit
import UIKit

/// Soft HT SoftAligningPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAligningPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBGBlooms(on: root)
        addDBGStems(on: root)
        addDBGLeaves(on: root)
        addDBGBees(on: root)
        addDBGDew(on: root)
        addDBGGrass(on: root)
        addDBGButterfly(on: root)
        addDBGStone(on: root)
        addDBGSoil(on: root)
        addDBGCloth(on: root)
        addDBGBase(on: root)
        addDBGShadow(on: root)
        polishSoftAligningPunchMossCrestMaterials(on: root)
    }

    private static func addDBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAligningPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBGStems(on root: SCNNode) {
        if root.childNode(withName: "htDBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAligningPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAligningPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBGBees(on root: SCNNode) {
        if root.childNode(withName: "htDBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAligningPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBGDew(on root: SCNNode) {
        if root.childNode(withName: "htDBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAligningPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAligningPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAligningPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBGStone(on root: SCNNode) {
        if root.childNode(withName: "htDBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAligningPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAligningPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAligningPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBGBase(on root: SCNNode) {
        if root.childNode(withName: "htDBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAligningPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAligningPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAligningPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
