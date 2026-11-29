import SceneKit
import UIKit

/// Soft HT SoftFingerLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFingerLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFioBlooms(on: root)
        addFioStems(on: root)
        addFioLeaves(on: root)
        addFioBees(on: root)
        addFioDew(on: root)
        addFioGrass(on: root)
        addFioButterfly(on: root)
        addFioStone(on: root)
        addFioSoil(on: root)
        addFioCloth(on: root)
        addFioBase(on: root)
        addFioShadow(on: root)
        polishSoftFingerLichenCrestMaterials(on: root)
    }

    private static func addFioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFingerLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFioStems(on root: SCNNode) {
        if root.childNode(withName: "htFioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFingerLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFingerLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFioBees(on root: SCNNode) {
        if root.childNode(withName: "htFioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFingerLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFioDew(on root: SCNNode) {
        if root.childNode(withName: "htFioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFingerLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFioGrass(on root: SCNNode) {
        if root.childNode(withName: "htFioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFingerLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFingerLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFioStone(on root: SCNNode) {
        if root.childNode(withName: "htFioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFingerLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFioSoil(on root: SCNNode) {
        if root.childNode(withName: "htFioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFingerLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFioCloth(on root: SCNNode) {
        if root.childNode(withName: "htFioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFingerLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFioBase(on root: SCNNode) {
        if root.childNode(withName: "htFioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFingerLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFioShadow(on root: SCNNode) {
        if root.childNode(withName: "htFioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFioShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFingerLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFingerLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
