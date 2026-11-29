import SceneKit
import UIKit

/// Soft HT SoftDentalRaspMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalRaspMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMMBlooms(on: root)
        addCMMStems(on: root)
        addCMMLeaves(on: root)
        addCMMBees(on: root)
        addCMMDew(on: root)
        addCMMGrass(on: root)
        addCMMButterfly(on: root)
        addCMMStone(on: root)
        addCMMSoil(on: root)
        addCMMCloth(on: root)
        addCMMBase(on: root)
        addCMMShadow(on: root)
        polishSoftDentalRaspMossCrestMaterials(on: root)
    }

    private static func addCMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalRaspMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMMStems(on root: SCNNode) {
        if root.childNode(withName: "htCMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalRaspMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalRaspMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMMBees(on root: SCNNode) {
        if root.childNode(withName: "htCMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalRaspMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMMDew(on root: SCNNode) {
        if root.childNode(withName: "htCMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalRaspMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalRaspMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalRaspMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMMStone(on root: SCNNode) {
        if root.childNode(withName: "htCMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalRaspMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDentalRaspMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDentalRaspMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMMBase(on root: SCNNode) {
        if root.childNode(withName: "htCMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDentalRaspMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDentalRaspMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalRaspMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
