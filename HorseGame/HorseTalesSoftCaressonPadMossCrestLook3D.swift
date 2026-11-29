import SceneKit
import UIKit

/// Soft HT SoftCaressonPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaressonPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLYBlooms(on: root)
        addFLYStems(on: root)
        addFLYLeaves(on: root)
        addFLYBees(on: root)
        addFLYDew(on: root)
        addFLYGrass(on: root)
        addFLYButterfly(on: root)
        addFLYStone(on: root)
        addFLYSoil(on: root)
        addFLYCloth(on: root)
        addFLYBase(on: root)
        addFLYShadow(on: root)
        polishSoftCaressonPadMossCrestMaterials(on: root)
    }

    private static func addFLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaressonPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLYStems(on root: SCNNode) {
        if root.childNode(withName: "htFLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaressonPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaressonPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLYBees(on root: SCNNode) {
        if root.childNode(withName: "htFLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaressonPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLYDew(on root: SCNNode) {
        if root.childNode(withName: "htFLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaressonPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaressonPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaressonPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLYStone(on root: SCNNode) {
        if root.childNode(withName: "htFLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaressonPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaressonPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaressonPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLYBase(on root: SCNNode) {
        if root.childNode(withName: "htFLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaressonPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaressonPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaressonPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
