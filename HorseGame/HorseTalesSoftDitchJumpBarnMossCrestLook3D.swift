import SceneKit
import UIKit

/// Soft HT SoftDitchJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDitchJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOABlooms(on: root)
        addFOAStems(on: root)
        addFOALeaves(on: root)
        addFOABees(on: root)
        addFOADew(on: root)
        addFOAGrass(on: root)
        addFOAButterfly(on: root)
        addFOAStone(on: root)
        addFOASoil(on: root)
        addFOACloth(on: root)
        addFOABase(on: root)
        addFOAShadow(on: root)
        polishSoftDitchJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDitchJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOAStems(on root: SCNNode) {
        if root.childNode(withName: "htFOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDitchJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDitchJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOABees(on root: SCNNode) {
        if root.childNode(withName: "htFOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDitchJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOADew(on root: SCNNode) {
        if root.childNode(withName: "htFOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDitchJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDitchJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDitchJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOAStone(on root: SCNNode) {
        if root.childNode(withName: "htFOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDitchJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOASoil(on root: SCNNode) {
        if root.childNode(withName: "htFOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDitchJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOACloth(on root: SCNNode) {
        if root.childNode(withName: "htFOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDitchJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOABase(on root: SCNNode) {
        if root.childNode(withName: "htFOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDitchJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDitchJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDitchJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
