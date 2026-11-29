import SceneKit
import UIKit

/// Soft HT SoftBobbinPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEOBlooms(on: root)
        addKEOStems(on: root)
        addKEOLeaves(on: root)
        addKEOBees(on: root)
        addKEODew(on: root)
        addKEOGrass(on: root)
        addKEOButterfly(on: root)
        addKEOStone(on: root)
        addKEOSoil(on: root)
        addKEOCloth(on: root)
        addKEOBase(on: root)
        addKEOShadow(on: root)
        polishSoftBobbinPinBarnMossCrestMaterials(on: root)
    }

    private static func addKEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEOStems(on root: SCNNode) {
        if root.childNode(withName: "htKEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEOBees(on root: SCNNode) {
        if root.childNode(withName: "htKEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEODew(on root: SCNNode) {
        if root.childNode(withName: "htKEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEOStone(on root: SCNNode) {
        if root.childNode(withName: "htKEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEOBase(on root: SCNNode) {
        if root.childNode(withName: "htKEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
