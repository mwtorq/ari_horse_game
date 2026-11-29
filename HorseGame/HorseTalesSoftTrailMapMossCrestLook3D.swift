import SceneKit
import UIKit

/// Soft HT SoftTrailMapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailMapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkoBlooms(on: root)
        addBkoStems(on: root)
        addBkoLeaves(on: root)
        addBkoBees(on: root)
        addBkoDew(on: root)
        addBkoGrass(on: root)
        addBkoButterfly(on: root)
        addBkoStone(on: root)
        addBkoSoil(on: root)
        addBkoCloth(on: root)
        addBkoBase(on: root)
        addBkoShadow(on: root)
        polishSoftTrailMapMossCrestMaterials(on: root)
    }

    private static func addBkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailMapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkoStems(on root: SCNNode) {
        if root.childNode(withName: "htBkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailMapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailMapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkoBees(on root: SCNNode) {
        if root.childNode(withName: "htBkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailMapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkoDew(on root: SCNNode) {
        if root.childNode(withName: "htBkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailMapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailMapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailMapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkoStone(on root: SCNNode) {
        if root.childNode(withName: "htBkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailMapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htBkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkoBase(on root: SCNNode) {
        if root.childNode(withName: "htBkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkoShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailMapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
