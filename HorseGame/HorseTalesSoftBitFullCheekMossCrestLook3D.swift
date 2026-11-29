import SceneKit
import UIKit

/// Soft HT SoftBitFullCheekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitFullCheekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZFBlooms(on: root)
        addHZFStems(on: root)
        addHZFLeaves(on: root)
        addHZFBees(on: root)
        addHZFDew(on: root)
        addHZFGrass(on: root)
        addHZFButterfly(on: root)
        addHZFStone(on: root)
        addHZFSoil(on: root)
        addHZFCloth(on: root)
        addHZFBase(on: root)
        addHZFShadow(on: root)
        polishSoftBitFullCheekMossCrestMaterials(on: root)
    }

    private static func addHZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitFullCheekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZFStems(on root: SCNNode) {
        if root.childNode(withName: "htHZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitFullCheekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitFullCheekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZFBees(on root: SCNNode) {
        if root.childNode(withName: "htHZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitFullCheekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZFDew(on root: SCNNode) {
        if root.childNode(withName: "htHZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitFullCheekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitFullCheekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitFullCheekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZFStone(on root: SCNNode) {
        if root.childNode(withName: "htHZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitFullCheekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitFullCheekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitFullCheekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZFBase(on root: SCNNode) {
        if root.childNode(withName: "htHZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitFullCheekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitFullCheekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitFullCheekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
