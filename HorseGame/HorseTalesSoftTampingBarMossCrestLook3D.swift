import SceneKit
import UIKit

/// Soft HT SoftTampingBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTampingBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLABlooms(on: root)
        addDLAStems(on: root)
        addDLALeaves(on: root)
        addDLABees(on: root)
        addDLADew(on: root)
        addDLAGrass(on: root)
        addDLAButterfly(on: root)
        addDLAStone(on: root)
        addDLASoil(on: root)
        addDLACloth(on: root)
        addDLABase(on: root)
        addDLAShadow(on: root)
        polishSoftTampingBarMossCrestMaterials(on: root)
    }

    private static func addDLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTampingBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLAStems(on root: SCNNode) {
        if root.childNode(withName: "htDLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTampingBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTampingBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLABees(on root: SCNNode) {
        if root.childNode(withName: "htDLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTampingBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLADew(on root: SCNNode) {
        if root.childNode(withName: "htDLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTampingBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTampingBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTampingBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLAStone(on root: SCNNode) {
        if root.childNode(withName: "htDLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTampingBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLASoil(on root: SCNNode) {
        if root.childNode(withName: "htDLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTampingBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLACloth(on root: SCNNode) {
        if root.childNode(withName: "htDLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTampingBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLABase(on root: SCNNode) {
        if root.childNode(withName: "htDLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTampingBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTampingBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTampingBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
