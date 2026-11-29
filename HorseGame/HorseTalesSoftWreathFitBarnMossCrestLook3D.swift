import SceneKit
import UIKit

/// Soft HT SoftWreathFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFIBlooms(on: root)
        addJFIStems(on: root)
        addJFILeaves(on: root)
        addJFIBees(on: root)
        addJFIDew(on: root)
        addJFIGrass(on: root)
        addJFIButterfly(on: root)
        addJFIStone(on: root)
        addJFISoil(on: root)
        addJFICloth(on: root)
        addJFIBase(on: root)
        addJFIShadow(on: root)
        polishSoftWreathFitBarnMossCrestMaterials(on: root)
    }

    private static func addJFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFIStems(on root: SCNNode) {
        if root.childNode(withName: "htJFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFIBees(on root: SCNNode) {
        if root.childNode(withName: "htJFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFIDew(on root: SCNNode) {
        if root.childNode(withName: "htJFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFIStone(on root: SCNNode) {
        if root.childNode(withName: "htJFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFISoil(on root: SCNNode) {
        if root.childNode(withName: "htJFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFICloth(on root: SCNNode) {
        if root.childNode(withName: "htJFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFIBase(on root: SCNNode) {
        if root.childNode(withName: "htJFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
