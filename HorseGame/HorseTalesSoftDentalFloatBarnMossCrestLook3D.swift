import SceneKit
import UIKit

/// Soft HT SoftDentalFloatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalFloatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEABlooms(on: root)
        addGEAStems(on: root)
        addGEALeaves(on: root)
        addGEABees(on: root)
        addGEADew(on: root)
        addGEAGrass(on: root)
        addGEAButterfly(on: root)
        addGEAStone(on: root)
        addGEASoil(on: root)
        addGEACloth(on: root)
        addGEABase(on: root)
        addGEAShadow(on: root)
        polishSoftDentalFloatBarnMossCrestMaterials(on: root)
    }

    private static func addGEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalFloatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEAStems(on root: SCNNode) {
        if root.childNode(withName: "htGEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalFloatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalFloatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEABees(on root: SCNNode) {
        if root.childNode(withName: "htGEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalFloatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEADew(on root: SCNNode) {
        if root.childNode(withName: "htGEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalFloatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalFloatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalFloatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEAStone(on root: SCNNode) {
        if root.childNode(withName: "htGEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalFloatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEASoil(on root: SCNNode) {
        if root.childNode(withName: "htGEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalFloatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEACloth(on root: SCNNode) {
        if root.childNode(withName: "htGEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalFloatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEABase(on root: SCNNode) {
        if root.childNode(withName: "htGEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalFloatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalFloatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalFloatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
