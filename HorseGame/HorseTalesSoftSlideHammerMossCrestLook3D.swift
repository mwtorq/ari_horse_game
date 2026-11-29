import SceneKit
import UIKit

/// Soft HT SoftSlideHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlideHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETGBlooms(on: root)
        addETGStems(on: root)
        addETGLeaves(on: root)
        addETGBees(on: root)
        addETGDew(on: root)
        addETGGrass(on: root)
        addETGButterfly(on: root)
        addETGStone(on: root)
        addETGSoil(on: root)
        addETGCloth(on: root)
        addETGBase(on: root)
        addETGShadow(on: root)
        polishSoftSlideHammerMossCrestMaterials(on: root)
    }

    private static func addETGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlideHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETGStems(on root: SCNNode) {
        if root.childNode(withName: "htETGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlideHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlideHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETGBees(on root: SCNNode) {
        if root.childNode(withName: "htETGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlideHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETGDew(on root: SCNNode) {
        if root.childNode(withName: "htETGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlideHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETGGrass(on root: SCNNode) {
        if root.childNode(withName: "htETGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlideHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlideHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETGStone(on root: SCNNode) {
        if root.childNode(withName: "htETGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlideHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETGSoil(on root: SCNNode) {
        if root.childNode(withName: "htETGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlideHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETGCloth(on root: SCNNode) {
        if root.childNode(withName: "htETGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlideHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETGBase(on root: SCNNode) {
        if root.childNode(withName: "htETGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlideHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETGShadow(on root: SCNNode) {
        if root.childNode(withName: "htETGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlideHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlideHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
