import SceneKit
import UIKit

/// Soft HT SoftSpearmintCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpearmintCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpqBlooms(on: root)
        addSpqStems(on: root)
        addSpqLeaves(on: root)
        addSpqBees(on: root)
        addSpqDew(on: root)
        addSpqGrass(on: root)
        addSpqButterfly(on: root)
        addSpqStone(on: root)
        addSpqSoil(on: root)
        addSpqCloth(on: root)
        addSpqBase(on: root)
        addSpqShadow(on: root)
        polishSoftSpearmintCrestMaterials(on: root)
    }

    private static func addSpqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpearmintCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpqStems(on root: SCNNode) {
        if root.childNode(withName: "htSpqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpearmintCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpearmintCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpqBees(on root: SCNNode) {
        if root.childNode(withName: "htSpqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpearmintCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpqDew(on root: SCNNode) {
        if root.childNode(withName: "htSpqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpearmintCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpearmintCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpearmintCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpqStone(on root: SCNNode) {
        if root.childNode(withName: "htSpqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpearmintCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpearmintCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpearmintCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpqBase(on root: SCNNode) {
        if root.childNode(withName: "htSpqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpearmintCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpearmintCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpearmintCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
