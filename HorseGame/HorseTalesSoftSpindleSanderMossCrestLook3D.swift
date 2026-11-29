import SceneKit
import UIKit

/// Soft HT SoftSpindleSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpindleSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJFBlooms(on: root)
        addDJFStems(on: root)
        addDJFLeaves(on: root)
        addDJFBees(on: root)
        addDJFDew(on: root)
        addDJFGrass(on: root)
        addDJFButterfly(on: root)
        addDJFStone(on: root)
        addDJFSoil(on: root)
        addDJFCloth(on: root)
        addDJFBase(on: root)
        addDJFShadow(on: root)
        polishSoftSpindleSanderMossCrestMaterials(on: root)
    }

    private static func addDJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpindleSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJFStems(on root: SCNNode) {
        if root.childNode(withName: "htDJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpindleSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpindleSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJFBees(on root: SCNNode) {
        if root.childNode(withName: "htDJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpindleSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJFDew(on root: SCNNode) {
        if root.childNode(withName: "htDJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpindleSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpindleSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpindleSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJFStone(on root: SCNNode) {
        if root.childNode(withName: "htDJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpindleSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpindleSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpindleSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJFBase(on root: SCNNode) {
        if root.childNode(withName: "htDJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpindleSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpindleSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpindleSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
