import SceneKit
import UIKit

/// Soft HT SoftMonarchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonarchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOneBlooms(on: root)
        addOneStems(on: root)
        addOneLeaves(on: root)
        addOneBees(on: root)
        addOneDew(on: root)
        addOneGrass(on: root)
        addOneButterfly(on: root)
        addOneStone(on: root)
        addOneSoil(on: root)
        addOneCloth(on: root)
        addOneBase(on: root)
        addOneShadow(on: root)
        polishSoftMonarchMossCrestMaterials(on: root)
    }

    private static func addOneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonarchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOneStems(on root: SCNNode) {
        if root.childNode(withName: "htOneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonarchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonarchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOneBees(on root: SCNNode) {
        if root.childNode(withName: "htOneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonarchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOneDew(on root: SCNNode) {
        if root.childNode(withName: "htOneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonarchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOneGrass(on root: SCNNode) {
        if root.childNode(withName: "htOneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonarchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonarchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOneStone(on root: SCNNode) {
        if root.childNode(withName: "htOneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonarchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOneSoil(on root: SCNNode) {
        if root.childNode(withName: "htOneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonarchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOneCloth(on root: SCNNode) {
        if root.childNode(withName: "htOneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonarchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOneBase(on root: SCNNode) {
        if root.childNode(withName: "htOneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonarchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOneShadow(on root: SCNNode) {
        if root.childNode(withName: "htOneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOneShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonarchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonarchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
