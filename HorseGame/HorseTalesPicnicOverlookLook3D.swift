import SceneKit
import UIKit

/// Soft HT picnicoverlook accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPicnicOverlookLook3D {

    static func applyAll(on root: SCNNode) {
        addTable(on: root)
        addBenches(on: root)
        addCloth(on: root)
        addBasket(on: root)
        addUmbrella(on: root)
        addView(on: root)
        addRail(on: root)
        addFlowers(on: root)
        addPath(on: root)
        addLantern(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishPicnicOverlookMaterials(on: root)
    

    }
    private static func addTable(on root: SCNNode) {
        if root.childNode(withName: "htOverlookTable", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookTable"
        let p = WorldCoords3D.place(.wildMeadow)
        let t = GeometryKit3D.picnicOverlookTable()
        t.position = SCNVector3(p.x + 4.0, 0, p.z - 3.0)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addBenches(on root: SCNNode) {
        if root.childNode(withName: "htOverlookBenches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookBenches"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.picnicOverlookBench(index: i)
            b.position = SCNVector3(p.x + 4.0, 0, p.z - 3.0 + (i == 0 ? -0.7 : 0.7))
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addCloth(on root: SCNNode) {
        if root.childNode(withName: "htOverlookCloth", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.picnicOverlookCloth()
        c.position = SCNVector3(p.x + 4.0, 0.8, p.z - 3.0)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htOverlookBasket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookBasket"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.picnicOverlookBasket()
        b.position = SCNVector3(p.x + 4.3, 0.8, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htOverlookUmbrella", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookUmbrella"
        let p = WorldCoords3D.place(.wildMeadow)
        let u = GeometryKit3D.picnicOverlookUmbrella()
        u.position = SCNVector3(p.x + 4.0, 0, p.z - 3.0)
        group.addChildNode(u)
        root.addChildNode(group)
    

    }
    private static func addView(on root: SCNNode) {
        if root.childNode(withName: "htOverlookView", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookView"
        let p = WorldCoords3D.place(.wildMeadow)
        let v = GeometryKit3D.picnicOverlookView()
        v.position = SCNVector3(p.x + 3.5, 0.85, p.z - 3.0)
        group.addChildNode(v)
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htOverlookRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookRail"
        let p = WorldCoords3D.place(.wildMeadow)
        let r = GeometryKit3D.picnicOverlookRail()
        r.position = SCNVector3(p.x + 4.0, 0, p.z - 4.2)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htOverlookFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookFlowers"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let f = GeometryKit3D.picnicOverlookFlower(index: i)
            f.position = SCNVector3(p.x + 3.0 + Float(i) * 0.5, 0, p.z - 4.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htOverlookPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookPath"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let s = GeometryKit3D.picnicOverlookPath(index: i)
            s.position = SCNVector3(p.x + 4.0, 0, p.z - 2.0 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htOverlookLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookLantern"
        let p = WorldCoords3D.place(.wildMeadow)
        let l = GeometryKit3D.picnicOverlookLantern()
        l.position = SCNVector3(p.x + 5.0, 0.8, p.z - 3.0)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htOverlookMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookMat"
        let p = WorldCoords3D.place(.wildMeadow)
        let m = GeometryKit3D.picnicOverlookMat()
        m.position = SCNVector3(p.x + 4.0, 0, p.z - 3.0)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htOverlookShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverlookShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.picnicOverlookShadow()
        s.position = SCNVector3(p.x + 4.0, 0.01, p.z - 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishPicnicOverlookMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htOverlookTable",
            "htOverlookBenches",
            "htOverlookCloth",
            "htOverlookBasket",
            "htOverlookUmbrella",
            "htOverlookView",
            "htOverlookRail",
            "htOverlookFlowers",
            "htOverlookPath",
            "htOverlookLantern",
            "htOverlookMat",
            "htOverlookShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
