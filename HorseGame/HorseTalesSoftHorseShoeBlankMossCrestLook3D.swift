import SceneKit
import UIKit

/// Soft HT SoftHorseShoeBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseShoeBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEABlooms(on: root)
        addCEAStems(on: root)
        addCEALeaves(on: root)
        addCEABees(on: root)
        addCEADew(on: root)
        addCEAGrass(on: root)
        addCEAButterfly(on: root)
        addCEAStone(on: root)
        addCEASoil(on: root)
        addCEACloth(on: root)
        addCEABase(on: root)
        addCEAShadow(on: root)
        polishSoftHorseShoeBlankMossCrestMaterials(on: root)
    }

    private static func addCEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseShoeBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEAStems(on root: SCNNode) {
        if root.childNode(withName: "htCEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseShoeBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseShoeBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEABees(on root: SCNNode) {
        if root.childNode(withName: "htCEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseShoeBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEADew(on root: SCNNode) {
        if root.childNode(withName: "htCEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseShoeBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseShoeBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseShoeBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEAStone(on root: SCNNode) {
        if root.childNode(withName: "htCEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseShoeBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEASoil(on root: SCNNode) {
        if root.childNode(withName: "htCEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHorseShoeBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEACloth(on root: SCNNode) {
        if root.childNode(withName: "htCEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHorseShoeBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEABase(on root: SCNNode) {
        if root.childNode(withName: "htCEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHorseShoeBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHorseShoeBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseShoeBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
