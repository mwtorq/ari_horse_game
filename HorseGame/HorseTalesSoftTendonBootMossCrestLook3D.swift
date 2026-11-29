import SceneKit
import UIKit

/// Soft HT SoftTendonBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTendonBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTLBlooms(on: root)
        addBTLStems(on: root)
        addBTLLeaves(on: root)
        addBTLBees(on: root)
        addBTLDew(on: root)
        addBTLGrass(on: root)
        addBTLButterfly(on: root)
        addBTLStone(on: root)
        addBTLSoil(on: root)
        addBTLCloth(on: root)
        addBTLBase(on: root)
        addBTLShadow(on: root)
        polishSoftTendonBootMossCrestMaterials(on: root)
    }

    private static func addBTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTendonBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTLStems(on root: SCNNode) {
        if root.childNode(withName: "htBTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTendonBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTendonBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTLBees(on root: SCNNode) {
        if root.childNode(withName: "htBTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTendonBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTLDew(on root: SCNNode) {
        if root.childNode(withName: "htBTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTendonBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTendonBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTendonBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTLStone(on root: SCNNode) {
        if root.childNode(withName: "htBTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTendonBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTendonBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTendonBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTLBase(on root: SCNNode) {
        if root.childNode(withName: "htBTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTendonBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTendonBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTendonBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
