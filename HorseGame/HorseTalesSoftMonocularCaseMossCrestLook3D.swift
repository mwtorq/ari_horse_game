import SceneKit
import UIKit

/// Soft HT SoftMonocularCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonocularCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTABlooms(on: root)
        addDTAStems(on: root)
        addDTALeaves(on: root)
        addDTABees(on: root)
        addDTADew(on: root)
        addDTAGrass(on: root)
        addDTAButterfly(on: root)
        addDTAStone(on: root)
        addDTASoil(on: root)
        addDTACloth(on: root)
        addDTABase(on: root)
        addDTAShadow(on: root)
        polishSoftMonocularCaseMossCrestMaterials(on: root)
    }

    private static func addDTABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonocularCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTAStems(on root: SCNNode) {
        if root.childNode(withName: "htDTAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonocularCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonocularCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTABees(on root: SCNNode) {
        if root.childNode(withName: "htDTABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonocularCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTADew(on root: SCNNode) {
        if root.childNode(withName: "htDTADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonocularCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonocularCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonocularCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTAStone(on root: SCNNode) {
        if root.childNode(withName: "htDTAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonocularCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTASoil(on root: SCNNode) {
        if root.childNode(withName: "htDTASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMonocularCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTACloth(on root: SCNNode) {
        if root.childNode(withName: "htDTACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMonocularCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTABase(on root: SCNNode) {
        if root.childNode(withName: "htDTABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMonocularCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMonocularCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonocularCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
