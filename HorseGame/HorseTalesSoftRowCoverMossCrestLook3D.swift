import SceneKit
import UIKit

/// Soft HT SoftRowCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRowCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQABlooms(on: root)
        addDQAStems(on: root)
        addDQALeaves(on: root)
        addDQABees(on: root)
        addDQADew(on: root)
        addDQAGrass(on: root)
        addDQAButterfly(on: root)
        addDQAStone(on: root)
        addDQASoil(on: root)
        addDQACloth(on: root)
        addDQABase(on: root)
        addDQAShadow(on: root)
        polishSoftRowCoverMossCrestMaterials(on: root)
    }

    private static func addDQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRowCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQAStems(on root: SCNNode) {
        if root.childNode(withName: "htDQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRowCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRowCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQABees(on root: SCNNode) {
        if root.childNode(withName: "htDQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRowCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQADew(on root: SCNNode) {
        if root.childNode(withName: "htDQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRowCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRowCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRowCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQAStone(on root: SCNNode) {
        if root.childNode(withName: "htDQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRowCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQASoil(on root: SCNNode) {
        if root.childNode(withName: "htDQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRowCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQACloth(on root: SCNNode) {
        if root.childNode(withName: "htDQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRowCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQABase(on root: SCNNode) {
        if root.childNode(withName: "htDQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRowCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRowCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRowCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
