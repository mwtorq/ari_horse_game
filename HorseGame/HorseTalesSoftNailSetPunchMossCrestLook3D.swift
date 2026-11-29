import SceneKit
import UIKit

/// Soft HT SoftNailSetPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailSetPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBCBlooms(on: root)
        addDBCStems(on: root)
        addDBCLeaves(on: root)
        addDBCBees(on: root)
        addDBCDew(on: root)
        addDBCGrass(on: root)
        addDBCButterfly(on: root)
        addDBCStone(on: root)
        addDBCSoil(on: root)
        addDBCCloth(on: root)
        addDBCBase(on: root)
        addDBCShadow(on: root)
        polishSoftNailSetPunchMossCrestMaterials(on: root)
    }

    private static func addDBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailSetPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBCStems(on root: SCNNode) {
        if root.childNode(withName: "htDBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailSetPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailSetPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBCBees(on root: SCNNode) {
        if root.childNode(withName: "htDBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailSetPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBCDew(on root: SCNNode) {
        if root.childNode(withName: "htDBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailSetPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailSetPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailSetPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBCStone(on root: SCNNode) {
        if root.childNode(withName: "htDBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailSetPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBCBase(on root: SCNNode) {
        if root.childNode(withName: "htDBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailSetPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
