import SceneKit
import UIKit

/// Soft HT SoftStandingWrapShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStandingWrapShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZYBlooms(on: root)
        addFZYStems(on: root)
        addFZYLeaves(on: root)
        addFZYBees(on: root)
        addFZYDew(on: root)
        addFZYGrass(on: root)
        addFZYButterfly(on: root)
        addFZYStone(on: root)
        addFZYSoil(on: root)
        addFZYCloth(on: root)
        addFZYBase(on: root)
        addFZYShadow(on: root)
        polishSoftStandingWrapShowMossCrestMaterials(on: root)
    }

    private static func addFZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStandingWrapShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZYStems(on root: SCNNode) {
        if root.childNode(withName: "htFZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStandingWrapShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStandingWrapShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZYBees(on root: SCNNode) {
        if root.childNode(withName: "htFZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStandingWrapShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZYDew(on root: SCNNode) {
        if root.childNode(withName: "htFZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStandingWrapShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStandingWrapShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStandingWrapShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZYStone(on root: SCNNode) {
        if root.childNode(withName: "htFZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStandingWrapShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStandingWrapShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStandingWrapShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZYBase(on root: SCNNode) {
        if root.childNode(withName: "htFZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStandingWrapShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStandingWrapShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStandingWrapShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
