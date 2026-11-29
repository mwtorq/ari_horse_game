import SceneKit
import UIKit

/// Soft HT SoftRainSheetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainSheetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHABlooms(on: root)
        addFHAStems(on: root)
        addFHALeaves(on: root)
        addFHABees(on: root)
        addFHADew(on: root)
        addFHAGrass(on: root)
        addFHAButterfly(on: root)
        addFHAStone(on: root)
        addFHASoil(on: root)
        addFHACloth(on: root)
        addFHABase(on: root)
        addFHAShadow(on: root)
        polishSoftRainSheetBarnMossCrestMaterials(on: root)
    }

    private static func addFHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainSheetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHAStems(on root: SCNNode) {
        if root.childNode(withName: "htFHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainSheetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainSheetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHABees(on root: SCNNode) {
        if root.childNode(withName: "htFHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainSheetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHADew(on root: SCNNode) {
        if root.childNode(withName: "htFHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainSheetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainSheetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainSheetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHAStone(on root: SCNNode) {
        if root.childNode(withName: "htFHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainSheetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHASoil(on root: SCNNode) {
        if root.childNode(withName: "htFHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainSheetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHACloth(on root: SCNNode) {
        if root.childNode(withName: "htFHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainSheetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHABase(on root: SCNNode) {
        if root.childNode(withName: "htFHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainSheetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainSheetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainSheetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
