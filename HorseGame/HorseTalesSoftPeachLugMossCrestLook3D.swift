import SceneKit
import UIKit

/// Soft HT SoftPeachLugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeachLugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCtiBlooms(on: root)
        addCtiStems(on: root)
        addCtiLeaves(on: root)
        addCtiBees(on: root)
        addCtiDew(on: root)
        addCtiGrass(on: root)
        addCtiButterfly(on: root)
        addCtiStone(on: root)
        addCtiSoil(on: root)
        addCtiCloth(on: root)
        addCtiBase(on: root)
        addCtiShadow(on: root)
        polishSoftPeachLugMossCrestMaterials(on: root)
    }

    private static func addCtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeachLugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtiStems(on root: SCNNode) {
        if root.childNode(withName: "htCtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeachLugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeachLugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtiBees(on root: SCNNode) {
        if root.childNode(withName: "htCtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeachLugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtiDew(on root: SCNNode) {
        if root.childNode(withName: "htCtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeachLugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeachLugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeachLugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtiStone(on root: SCNNode) {
        if root.childNode(withName: "htCtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeachLugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachLugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachLugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtiBase(on root: SCNNode) {
        if root.childNode(withName: "htCtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachLugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachLugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeachLugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
