import SceneKit
import UIKit

/// Soft HT SoftHayloftDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTABlooms(on: root)
        addGTAStems(on: root)
        addGTALeaves(on: root)
        addGTABees(on: root)
        addGTADew(on: root)
        addGTAGrass(on: root)
        addGTAButterfly(on: root)
        addGTAStone(on: root)
        addGTASoil(on: root)
        addGTACloth(on: root)
        addGTABase(on: root)
        addGTAShadow(on: root)
        polishSoftHayloftDoorMossCrestMaterials(on: root)
    }

    private static func addGTABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTAStems(on root: SCNNode) {
        if root.childNode(withName: "htGTAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTABees(on root: SCNNode) {
        if root.childNode(withName: "htGTABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTADew(on root: SCNNode) {
        if root.childNode(withName: "htGTADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTAStone(on root: SCNNode) {
        if root.childNode(withName: "htGTAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTASoil(on root: SCNNode) {
        if root.childNode(withName: "htGTASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTACloth(on root: SCNNode) {
        if root.childNode(withName: "htGTACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTABase(on root: SCNNode) {
        if root.childNode(withName: "htGTABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
