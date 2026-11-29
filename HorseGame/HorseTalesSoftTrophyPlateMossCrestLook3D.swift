import SceneKit
import UIKit

/// Soft HT SoftTrophyPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPYBlooms(on: root)
        addIPYStems(on: root)
        addIPYLeaves(on: root)
        addIPYBees(on: root)
        addIPYDew(on: root)
        addIPYGrass(on: root)
        addIPYButterfly(on: root)
        addIPYStone(on: root)
        addIPYSoil(on: root)
        addIPYCloth(on: root)
        addIPYBase(on: root)
        addIPYShadow(on: root)
        polishSoftTrophyPlateMossCrestMaterials(on: root)
    }

    private static func addIPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPYStems(on root: SCNNode) {
        if root.childNode(withName: "htIPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPYBees(on root: SCNNode) {
        if root.childNode(withName: "htIPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPYDew(on root: SCNNode) {
        if root.childNode(withName: "htIPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPYStone(on root: SCNNode) {
        if root.childNode(withName: "htIPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPYBase(on root: SCNNode) {
        if root.childNode(withName: "htIPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
