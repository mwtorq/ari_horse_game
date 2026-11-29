import SceneKit
import UIKit

/// Soft HT SoftBatRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNIBlooms(on: root)
        addGNIStems(on: root)
        addGNILeaves(on: root)
        addGNIBees(on: root)
        addGNIDew(on: root)
        addGNIGrass(on: root)
        addGNIButterfly(on: root)
        addGNIStone(on: root)
        addGNISoil(on: root)
        addGNICloth(on: root)
        addGNIBase(on: root)
        addGNIShadow(on: root)
        polishSoftBatRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNIStems(on root: SCNNode) {
        if root.childNode(withName: "htGNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNIBees(on root: SCNNode) {
        if root.childNode(withName: "htGNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNIDew(on root: SCNNode) {
        if root.childNode(withName: "htGNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNIStone(on root: SCNNode) {
        if root.childNode(withName: "htGNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNISoil(on root: SCNNode) {
        if root.childNode(withName: "htGNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNICloth(on root: SCNNode) {
        if root.childNode(withName: "htGNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNIBase(on root: SCNNode) {
        if root.childNode(withName: "htGNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
