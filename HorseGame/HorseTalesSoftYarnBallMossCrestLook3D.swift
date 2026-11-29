import SceneKit
import UIKit

/// Soft HT SoftYarnBallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarnBallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLniBlooms(on: root)
        addLniStems(on: root)
        addLniLeaves(on: root)
        addLniBees(on: root)
        addLniDew(on: root)
        addLniGrass(on: root)
        addLniButterfly(on: root)
        addLniStone(on: root)
        addLniSoil(on: root)
        addLniCloth(on: root)
        addLniBase(on: root)
        addLniShadow(on: root)
        polishSoftYarnBallMossCrestMaterials(on: root)
    }

    private static func addLniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarnBallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLniStems(on root: SCNNode) {
        if root.childNode(withName: "htLniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarnBallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarnBallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLniBees(on root: SCNNode) {
        if root.childNode(withName: "htLniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarnBallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLniDew(on root: SCNNode) {
        if root.childNode(withName: "htLniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarnBallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLniGrass(on root: SCNNode) {
        if root.childNode(withName: "htLniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarnBallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarnBallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLniStone(on root: SCNNode) {
        if root.childNode(withName: "htLniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarnBallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLniSoil(on root: SCNNode) {
        if root.childNode(withName: "htLniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarnBallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLniCloth(on root: SCNNode) {
        if root.childNode(withName: "htLniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarnBallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLniBase(on root: SCNNode) {
        if root.childNode(withName: "htLniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarnBallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLniShadow(on root: SCNNode) {
        if root.childNode(withName: "htLniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLniShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarnBallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarnBallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
