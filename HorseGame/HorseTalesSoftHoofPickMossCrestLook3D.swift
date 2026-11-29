import SceneKit
import UIKit

/// Soft HT SoftHoofPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOycBlooms(on: root)
        addOycStems(on: root)
        addOycLeaves(on: root)
        addOycBees(on: root)
        addOycDew(on: root)
        addOycGrass(on: root)
        addOycButterfly(on: root)
        addOycStone(on: root)
        addOycSoil(on: root)
        addOycCloth(on: root)
        addOycBase(on: root)
        addOycShadow(on: root)
        polishSoftHoofPickMossCrestMaterials(on: root)
    }

    private static func addOycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOycStems(on root: SCNNode) {
        if root.childNode(withName: "htOycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOycBees(on root: SCNNode) {
        if root.childNode(withName: "htOycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOycDew(on root: SCNNode) {
        if root.childNode(withName: "htOycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOycGrass(on root: SCNNode) {
        if root.childNode(withName: "htOycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOycStone(on root: SCNNode) {
        if root.childNode(withName: "htOycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOycSoil(on root: SCNNode) {
        if root.childNode(withName: "htOycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOycCloth(on root: SCNNode) {
        if root.childNode(withName: "htOycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOycBase(on root: SCNNode) {
        if root.childNode(withName: "htOycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOycShadow(on root: SCNNode) {
        if root.childNode(withName: "htOycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOycShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
