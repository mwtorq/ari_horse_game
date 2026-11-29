import SceneKit
import UIKit

/// Soft HT SoftStropBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStropBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEQBlooms(on: root)
        addCEQStems(on: root)
        addCEQLeaves(on: root)
        addCEQBees(on: root)
        addCEQDew(on: root)
        addCEQGrass(on: root)
        addCEQButterfly(on: root)
        addCEQStone(on: root)
        addCEQSoil(on: root)
        addCEQCloth(on: root)
        addCEQBase(on: root)
        addCEQShadow(on: root)
        polishSoftStropBoardMossCrestMaterials(on: root)
    }

    private static func addCEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStropBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEQStems(on root: SCNNode) {
        if root.childNode(withName: "htCEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStropBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStropBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEQBees(on root: SCNNode) {
        if root.childNode(withName: "htCEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStropBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEQDew(on root: SCNNode) {
        if root.childNode(withName: "htCEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStropBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStropBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStropBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEQStone(on root: SCNNode) {
        if root.childNode(withName: "htCEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStropBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStropBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStropBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEQBase(on root: SCNNode) {
        if root.childNode(withName: "htCEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStropBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStropBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStropBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
