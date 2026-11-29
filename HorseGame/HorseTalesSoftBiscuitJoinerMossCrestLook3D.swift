import SceneKit
import UIKit

/// Soft HT SoftBiscuitJoinerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBiscuitJoinerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFIBlooms(on: root)
        addDFIStems(on: root)
        addDFILeaves(on: root)
        addDFIBees(on: root)
        addDFIDew(on: root)
        addDFIGrass(on: root)
        addDFIButterfly(on: root)
        addDFIStone(on: root)
        addDFISoil(on: root)
        addDFICloth(on: root)
        addDFIBase(on: root)
        addDFIShadow(on: root)
        polishSoftBiscuitJoinerMossCrestMaterials(on: root)
    }

    private static func addDFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBiscuitJoinerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFIStems(on root: SCNNode) {
        if root.childNode(withName: "htDFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBiscuitJoinerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBiscuitJoinerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFIBees(on root: SCNNode) {
        if root.childNode(withName: "htDFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBiscuitJoinerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFIDew(on root: SCNNode) {
        if root.childNode(withName: "htDFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBiscuitJoinerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBiscuitJoinerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBiscuitJoinerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFIStone(on root: SCNNode) {
        if root.childNode(withName: "htDFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBiscuitJoinerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFISoil(on root: SCNNode) {
        if root.childNode(withName: "htDFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBiscuitJoinerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFICloth(on root: SCNNode) {
        if root.childNode(withName: "htDFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBiscuitJoinerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFIBase(on root: SCNNode) {
        if root.childNode(withName: "htDFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBiscuitJoinerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBiscuitJoinerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBiscuitJoinerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
