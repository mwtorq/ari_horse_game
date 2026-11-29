import SceneKit
import UIKit

/// Soft HT SoftClothespinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClothespinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRniBlooms(on: root)
        addRniStems(on: root)
        addRniLeaves(on: root)
        addRniBees(on: root)
        addRniDew(on: root)
        addRniGrass(on: root)
        addRniButterfly(on: root)
        addRniStone(on: root)
        addRniSoil(on: root)
        addRniCloth(on: root)
        addRniBase(on: root)
        addRniShadow(on: root)
        polishSoftClothespinMossCrestMaterials(on: root)
    }

    private static func addRniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softClothespinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRniStems(on root: SCNNode) {
        if root.childNode(withName: "htRniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softClothespinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softClothespinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRniBees(on root: SCNNode) {
        if root.childNode(withName: "htRniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softClothespinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRniDew(on root: SCNNode) {
        if root.childNode(withName: "htRniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softClothespinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRniGrass(on root: SCNNode) {
        if root.childNode(withName: "htRniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softClothespinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softClothespinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRniStone(on root: SCNNode) {
        if root.childNode(withName: "htRniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softClothespinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRniSoil(on root: SCNNode) {
        if root.childNode(withName: "htRniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClothespinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRniCloth(on root: SCNNode) {
        if root.childNode(withName: "htRniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClothespinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRniBase(on root: SCNNode) {
        if root.childNode(withName: "htRniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClothespinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRniShadow(on root: SCNNode) {
        if root.childNode(withName: "htRniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRniShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClothespinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClothespinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
