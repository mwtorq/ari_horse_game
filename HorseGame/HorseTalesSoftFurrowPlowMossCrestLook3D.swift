import SceneKit
import UIKit

/// Soft HT SoftFurrowPlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFurrowPlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCALBlooms(on: root)
        addCALStems(on: root)
        addCALLeaves(on: root)
        addCALBees(on: root)
        addCALDew(on: root)
        addCALGrass(on: root)
        addCALButterfly(on: root)
        addCALStone(on: root)
        addCALSoil(on: root)
        addCALCloth(on: root)
        addCALBase(on: root)
        addCALShadow(on: root)
        polishSoftFurrowPlowMossCrestMaterials(on: root)
    }

    private static func addCALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFurrowPlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCALStems(on root: SCNNode) {
        if root.childNode(withName: "htCALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFurrowPlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFurrowPlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCALBees(on root: SCNNode) {
        if root.childNode(withName: "htCALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFurrowPlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCALDew(on root: SCNNode) {
        if root.childNode(withName: "htCALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFurrowPlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCALGrass(on root: SCNNode) {
        if root.childNode(withName: "htCALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFurrowPlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFurrowPlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCALStone(on root: SCNNode) {
        if root.childNode(withName: "htCALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFurrowPlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCALSoil(on root: SCNNode) {
        if root.childNode(withName: "htCALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFurrowPlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCALCloth(on root: SCNNode) {
        if root.childNode(withName: "htCALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFurrowPlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCALBase(on root: SCNNode) {
        if root.childNode(withName: "htCALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFurrowPlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCALShadow(on root: SCNNode) {
        if root.childNode(withName: "htCALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCALShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFurrowPlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFurrowPlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
