import SceneKit
import UIKit

/// Soft HT SoftCotterPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCotterPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQABlooms(on: root)
        addCQAStems(on: root)
        addCQALeaves(on: root)
        addCQABees(on: root)
        addCQADew(on: root)
        addCQAGrass(on: root)
        addCQAButterfly(on: root)
        addCQAStone(on: root)
        addCQASoil(on: root)
        addCQACloth(on: root)
        addCQABase(on: root)
        addCQAShadow(on: root)
        polishSoftCotterPinMossCrestMaterials(on: root)
    }

    private static func addCQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCotterPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQAStems(on root: SCNNode) {
        if root.childNode(withName: "htCQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCotterPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCotterPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQABees(on root: SCNNode) {
        if root.childNode(withName: "htCQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCotterPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQADew(on root: SCNNode) {
        if root.childNode(withName: "htCQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCotterPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCotterPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCotterPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQAStone(on root: SCNNode) {
        if root.childNode(withName: "htCQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCotterPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQASoil(on root: SCNNode) {
        if root.childNode(withName: "htCQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCotterPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQACloth(on root: SCNNode) {
        if root.childNode(withName: "htCQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCotterPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQABase(on root: SCNNode) {
        if root.childNode(withName: "htCQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCotterPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCotterPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCotterPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
