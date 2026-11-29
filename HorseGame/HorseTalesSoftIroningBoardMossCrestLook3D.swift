import SceneKit
import UIKit

/// Soft HT SoftIroningBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIroningBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZIBlooms(on: root)
        addDZIStems(on: root)
        addDZILeaves(on: root)
        addDZIBees(on: root)
        addDZIDew(on: root)
        addDZIGrass(on: root)
        addDZIButterfly(on: root)
        addDZIStone(on: root)
        addDZISoil(on: root)
        addDZICloth(on: root)
        addDZIBase(on: root)
        addDZIShadow(on: root)
        polishSoftIroningBoardMossCrestMaterials(on: root)
    }

    private static func addDZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIroningBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZIStems(on root: SCNNode) {
        if root.childNode(withName: "htDZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIroningBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIroningBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZIBees(on root: SCNNode) {
        if root.childNode(withName: "htDZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIroningBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZIDew(on root: SCNNode) {
        if root.childNode(withName: "htDZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIroningBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIroningBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIroningBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZIStone(on root: SCNNode) {
        if root.childNode(withName: "htDZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIroningBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZISoil(on root: SCNNode) {
        if root.childNode(withName: "htDZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIroningBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZICloth(on root: SCNNode) {
        if root.childNode(withName: "htDZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIroningBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZIBase(on root: SCNNode) {
        if root.childNode(withName: "htDZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIroningBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIroningBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIroningBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
