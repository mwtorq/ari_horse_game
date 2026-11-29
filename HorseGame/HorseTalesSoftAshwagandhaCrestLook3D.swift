import SceneKit
import UIKit

/// Soft HT SoftAshwagandhaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshwagandhaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsiBlooms(on: root)
        addAsiStems(on: root)
        addAsiLeaves(on: root)
        addAsiBees(on: root)
        addAsiDew(on: root)
        addAsiGrass(on: root)
        addAsiButterfly(on: root)
        addAsiStone(on: root)
        addAsiSoil(on: root)
        addAsiCloth(on: root)
        addAsiBase(on: root)
        addAsiShadow(on: root)
        polishSoftAshwagandhaCrestMaterials(on: root)
    }

    private static func addAsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshwagandhaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsiStems(on root: SCNNode) {
        if root.childNode(withName: "htAsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshwagandhaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshwagandhaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsiBees(on root: SCNNode) {
        if root.childNode(withName: "htAsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshwagandhaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsiDew(on root: SCNNode) {
        if root.childNode(withName: "htAsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshwagandhaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshwagandhaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshwagandhaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsiStone(on root: SCNNode) {
        if root.childNode(withName: "htAsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshwagandhaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshwagandhaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshwagandhaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsiBase(on root: SCNNode) {
        if root.childNode(withName: "htAsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshwagandhaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshwagandhaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshwagandhaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
