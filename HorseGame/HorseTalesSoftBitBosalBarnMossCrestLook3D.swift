import SceneKit
import UIKit

/// Soft HT SoftBitBosalBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitBosalBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZABlooms(on: root)
        addHZAStems(on: root)
        addHZALeaves(on: root)
        addHZABees(on: root)
        addHZADew(on: root)
        addHZAGrass(on: root)
        addHZAButterfly(on: root)
        addHZAStone(on: root)
        addHZASoil(on: root)
        addHZACloth(on: root)
        addHZABase(on: root)
        addHZAShadow(on: root)
        polishSoftBitBosalBarnMossCrestMaterials(on: root)
    }

    private static func addHZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitBosalBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZAStems(on root: SCNNode) {
        if root.childNode(withName: "htHZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitBosalBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitBosalBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZABees(on root: SCNNode) {
        if root.childNode(withName: "htHZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitBosalBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZADew(on root: SCNNode) {
        if root.childNode(withName: "htHZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitBosalBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitBosalBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitBosalBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZAStone(on root: SCNNode) {
        if root.childNode(withName: "htHZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitBosalBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZASoil(on root: SCNNode) {
        if root.childNode(withName: "htHZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitBosalBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZACloth(on root: SCNNode) {
        if root.childNode(withName: "htHZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitBosalBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZABase(on root: SCNNode) {
        if root.childNode(withName: "htHZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitBosalBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitBosalBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitBosalBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
